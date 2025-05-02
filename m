From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkttyagent not found by machinectl
Date: Fri, 02 May 2025 09:07:43 +0000
Message-ID: <403358.c2846727524@nixpkgs.nixlore.dev>
In-Reply-To: <403358@nixpkgs.nixlore.dev>
References: <403358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403358#issuecomment-2846727524
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Polkit is not installed by NixOS by default. This is expected behaviour. You should enable polkit if you want to use polkit.
