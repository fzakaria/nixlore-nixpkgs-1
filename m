From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add hotlinks to package and module reviewing guides, minor touchups
Date: Fri, 27 Oct 2023 21:19:17 +0000
Message-ID: <263575.rc1375053202@nixpkgs.nixlore.dev>
In-Reply-To: <263575.patch.8feb68f9653d@nixpkgs.nixlore.dev>
References: <263575@nixpkgs.nixlore.dev> <263575.patch.8feb68f9653d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263575#discussion_r1375053202
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -556,6 +556,7 @@ Pull requests should not be squash merged in order to keep complete commit messa
>  If you removed packages or made some major NixOS changes, write about it in the release notes for the next stable release in [`nixos/doc/manual/release-notes`](./nixos/doc/manual/release-notes).
>  
>  ### File naming and organisation
> +[file-naming-and-organisation]: #file-naming-and-organisation

Unfortunately these only work locally in the file, changing the title will still break pages linking to it..

What _should_ work, and I really think we should have that, is custom HTML anchors like
```markdown
<a name="location"></a>
```
Can you try that and confirm whether it works?
