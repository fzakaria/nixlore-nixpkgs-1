From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any way for LD_LIBRARY_PATH to *not* break nix-env's absolute paths for dynamic libs
Date: Thu, 19 Jun 2025 18:59:15 +0000
Message-ID: <327854.c2988924872@nixpkgs.nixlore.dev>
In-Reply-To: <327854@nixpkgs.nixlore.dev>
References: <327854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327854#issuecomment-2988924872
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atry

Actually I just forgot to add the license file. Thanks for the reminder.

Some notes:

- The project has been extended beyond its original purpose, allowing overriding arbitrary libraries and environment variables. This can be a security risk depending on your threat model.
- The project has triggered multiple glibc bugs leading to program crashes. I worked around most of them but I don't know if anything is left behind. Take care if you want to enable it globally.
- Currently the configuration file lacks proper documentation. Though the examples should be sufficient to fix runpath problems discussed in this issue.
