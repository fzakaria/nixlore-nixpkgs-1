From: "Paktosan" <Paktosan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Misleading Ansible packages
Date: Tue, 08 Oct 2024 20:40:22 +0000
Message-ID: <347343.c2400780556@nixpkgs.nixlore.dev>
In-Reply-To: <347343@nixpkgs.nixlore.dev>
References: <347343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347343#issuecomment-2400780556
X-GitHub-Login: Paktosan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest to modify the `ansible` package so it uses the proper version of the community version and add a new `ansible-core` package which actually only installs `ansible-core`.
