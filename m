From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: 2.0.0 -> 2.0.21, jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Wed, 11 Dec 2024 16:01:41 +0000
Message-ID: <360031.rc1880472421@nixpkgs.nixlore.dev>
In-Reply-To: <360031.rc1871263804@nixpkgs.nixlore.dev>
References: <360031@nixpkgs.nixlore.dev> <360031.rc1871263804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360031#discussion_r1880472421
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
> @@ -19,7 +19,7 @@ To test the build process of every IDE (as well as the process for adding plugin
>   - This will update binary IDEs and plugins, and automatically commit them
>   - Source builds need a bit more effort, as they **aren't automated at the moment**:
>     - Find the build of the stable release you want to target (usually different for pycharm and idea, should have three components)
> -   - I find this at https://jetbrains.com/updates/updates.xml (search for `product name="`, then `fullNumber`)
> +   - Build number is avaliable at https://www.jetbrains.com/idea/download/other.html for idea and https://www.jetbrains.com/pycharm/download/other.html for pycharm

Nit: maybe this would be more readable with a nested list?

```md
- You can find the build number at
  - idea: https://www.jetbrains.com/idea/download/other.html
  - pycharm: https://www.jetbrains.com/pycharm/download/other.html
```
