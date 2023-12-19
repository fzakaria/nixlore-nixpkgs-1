From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `isabelle vscode` fails to open
Date: Tue, 19 Dec 2023 06:29:16 +0000
Message-ID: <275159.c1862197131@nixpkgs.nixlore.dev>
In-Reply-To: <275159@nixpkgs.nixlore.dev>
References: <275159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275159#issuecomment-1862197131
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jvanbruegge thanks for the reply, that makes sense. I did try swapping the bundled electron for one from nixos and that did make it possible to launch VSCodium via `isabelle vscode`, however basic tasks such as opening the integrated terminal crashed VSCodium and it didn't seem like Isabelle was working properly with the `.thy` files I tried.

I also won't have that much time to look into it further soon.

@Synthetica9 @bobby285271 @LudovicoPiero as VSCodium maintainers, is there any chance you have some relevant tips or are able to help with this please? The `isabelle` package bundles a modified version of VSCodium but it is crashing as described in this issue.
