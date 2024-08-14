From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli-extensions.ssh: init at 2.0.5
Date: Wed, 14 Aug 2024 05:28:12 +0000
Message-ID: <334452.c2287884918@nixpkgs.nixlore.dev>
In-Reply-To: <334452@nixpkgs.nixlore.dev>
References: <334452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334452#issuecomment-2287884918
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Gordon-BP, thanks for you contribution! Some points regarding the commit structure:

1. Adding yourself as maintainer should be done in a separate commit, this should be the first commit of this PR. Commit title should be `maintainers: add gordon-bp`
2. Add the oschmod dependency next. There is a colon missing in the commit title.
3. Then add the extension you want to package, commit title `azure-cli-extensions.ssh: init at 2.0.5`

Regarding the update of generated extensions: this has already be done for 2.63.0. Of cause, the extensions get updated continuously, but I don't think we need to update these that often without a concrete reason. Each extension still needs to be updated in a separate commit with a correct commit title. There is a helper script in the package dir, but it usually also requires some manual work.
