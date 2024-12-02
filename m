From: "danobi" <danobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblldb cannot find python installation
Date: Mon, 02 Dec 2024 19:42:34 +0000
Message-ID: <329246.c2512603938@nixpkgs.nixlore.dev>
In-Reply-To: <329246@nixpkgs.nixlore.dev>
References: <329246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329246#issuecomment-2512603938
X-GitHub-Login: danobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @baiwfg2 , this was fixed on bpftrace side in https://github.com/bpftrace/bpftrace/commit/0e71958ce4a38bd5aa5fb7d090da9a167547d797 . Please check that your build contains that commit
