From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayskull: init at 2.9.1
Date: Mon, 30 Jun 2025 18:26:35 +0000
Message-ID: <421301.c3020274949@nixpkgs.nixlore.dev>
In-Reply-To: <421301@nixpkgs.nixlore.dev>
References: <421301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421301#issuecomment-3020274949
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like ruamel-yaml is just a well-used dependency despite having no maintainer in nixpkgs. Rebasing to staging, and splitting off the other ruamel-yaml fixes and adoption into a separate PR.
