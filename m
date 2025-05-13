From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Tue, 13 May 2025 01:47:12 +0000
Message-ID: <405187.rc2085779428@nixpkgs.nixlore.dev>
In-Reply-To: <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2085779428
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,30 @@ Before adding a new package, please consider the following questions:
> [...]
> +* How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.
> +* Is the software maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies or could endanger data integrity should see regular maintenance.
>  * Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
>    * In case you are not able to maintain the package you wrote, you can seek someone to fill that role, effectively adopting the package.
>  
>  If any of these questions' answer is no, then you should probably not add the package.
>  
> +Special care has to be taken with security-critical software components.

```suggestion
Special care has to be taken with security-critical software components.

```
Nitpick: there really should be a space here. Additionally, the first couple bullet points fit better with the first list.
