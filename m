From: "OluchiTheAnalyst" <OluchiTheAnalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Thu, 03 Apr 2025 09:29:09 +0000
Message-ID: <395109.c2775065249@nixpkgs.nixlore.dev>
In-Reply-To: <395109@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#issuecomment-2775065249
X-GitHub-Login: OluchiTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @OluchiTheAnalyst We're very close to the finish line, you just need to do a rebase and make sure that the `maintainers: add` commit comes first, and rename it so it's a lower case `maintainers`. To do this,, you need to:
> 
> ```
> $ git rebase -i HEAD~2
> ```
> 
> This will open the two commits in your editor as:
> 
> ```
> pick 965310cf7a24 cnsprcy: 0.2.0 -> 0.3.2
> pick 968a1f59739e Maintainers: add oluchitheanalyst
> ```
> 
> In this order, the commit on top is the one that's first. So we need to move the `maintainers: add` to the top. We also change the preceding word from `pick` to `reword` because we want to rename it from `Maintainers` to `maintainers`:
> 
> ```
> reword 968a1f59739e Maintainers: add oluchitheanalyst
> pick 965310cf7a24 cnsprcy: 0.2.0 -> 0.3.2
> ```
> 
> After this, save and a code editor instance will open up where you can change the commit name. Save that as well and push, and we should be good to go.

@eljamm Done!
