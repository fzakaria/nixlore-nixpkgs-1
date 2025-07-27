From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mailmap:_add_Martin_H=C3=A4cker?=
Date: Sun, 27 Jul 2025 07:33:54 +0000
Message-ID: <425318.rc2233829632@nixpkgs.nixlore.dev>
In-Reply-To: <425318.rc2233155195@nixpkgs.nixlore.dev>
References: <425318@nixpkgs.nixlore.dev> <425318.rc2233155195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425318#discussion_r2233829632
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.mailmap b/.mailmap
> @@ -18,6 +18,8 @@ Jörg Thalheim <joerg@thalheim.io> <Mic92@users.noreply.github.com>
>  Lin Jian <me@linj.tech> <linj.dev@outlook.com>
>  Lin Jian <me@linj.tech> <75130626+jian-lin@users.noreply.github.com>
>  Martin Weinelt <hexa@darmstadt.ccc.de> <mweinelt@users.noreply.github.com>
> +# Remove unicode line direction change character from my name so less tools get confused by those commits

It was my suggestion in response to your comment, @Aleksanaa , that this PR would introduce reverse direction the issue to folks editing this file.

Inspecting the [commit message](https://github.com/NixOS/nixpkgs/pull/425318/commits/0ccf46139c3863c24ea9f8c90b0d68ccd8741fa3) more close, @dwt, has already provided additional information in it, so I agree the comment here would make a bad precedent and should be removed given that the commit message provide additional context.
