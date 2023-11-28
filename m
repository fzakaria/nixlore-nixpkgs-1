From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add writable option to services.ttyd
Date: Tue, 28 Nov 2023 14:42:56 +0000
Message-ID: <268504.c1829985843@nixpkgs.nixlore.dev>
In-Reply-To: <268504@nixpkgs.nixlore.dev>
References: <268504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268504#issuecomment-1829985843
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `login` entrypoint should be configurable. Some might want to configure this to run `htop`, or `glances`, or `nvtop`, where  `writeable = false;` might makes sense. But until then it would make sense to default to `writeable = true;`.
