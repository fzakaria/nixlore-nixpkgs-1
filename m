From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix hashes
Date: Tue, 20 May 2025 16:42:14 +0000
Message-ID: <409116.c2895165899@nixpkgs.nixlore.dev>
In-Reply-To: <409116@nixpkgs.nixlore.dev>
References: <409116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409116#issuecomment-2895165899
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this need to be backported as well?

I don't think so. On the `nixos-25.05` branch, there are no hashes for `chromium-linux`. Also, `aider-chat-full` builds fine.
