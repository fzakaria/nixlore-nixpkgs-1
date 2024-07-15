From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp service failure on hardened kernel
Date: Mon, 15 Jul 2024 15:01:19 +0000
Message-ID: <327382.c2228714885@nixpkgs.nixlore.dev>
In-Reply-To: <327382@nixpkgs.nixlore.dev>
References: <327382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327382#issuecomment-2228714885
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try with the latest kernel, though I am not sure how a kernel change could be impacting this.

EDIT: it is failing to load BPF programs, using the latest kernel (6.9+ as of now) should fix things.
