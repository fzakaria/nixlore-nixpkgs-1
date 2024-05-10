From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: patch to fix unlocking encrypted fs at boot with bcachefs-tools-1.7.0
Date: Fri, 10 May 2024 05:35:17 +0000
Message-ID: <310504.r2049283500@nixpkgs.nixlore.dev>
In-Reply-To: <310504@nixpkgs.nixlore.dev>
References: <310504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310504#pullrequestreview-2049283500
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR title should be "Patch to fix boot with *encrypted* root".

Result of `nixpkgs-review pr 310504` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bcachefs-tools
