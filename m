From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Thu, 03 Apr 2025 21:43:14 +0000
Message-ID: <365854.r2741236548@nixpkgs.nixlore.dev>
In-Reply-To: <365854@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#pullrequestreview-2741236548
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does an empty pam config work? Like `security.pam.services.vmtoolsd = { };`, I've seen this working for many other services.
