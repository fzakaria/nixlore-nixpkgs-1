From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add hotlinks to package and module reviewing guides, minor touchups
Date: Fri, 27 Oct 2023 21:22:52 +0000
Message-ID: <263575.rc1375055518@nixpkgs.nixlore.dev>
In-Reply-To: <263575.rc1375053202@nixpkgs.nixlore.dev>
References: <263575@nixpkgs.nixlore.dev> <263575.rc1375053202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263575#discussion_r1375055518
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -556,6 +556,7 @@ Pull requests should not be squash merged in order to keep complete commit messa
>  If you removed packages or made some major NixOS changes, write about it in the release notes for the next stable release in [`nixos/doc/manual/release-notes`](./nixos/doc/manual/release-notes).
>  
>  ### File naming and organisation
> +[file-naming-and-organisation]: #file-naming-and-organisation

Is pandoc commonmark notation supported?
```markdown
### File naming and organisation {#location}
```
