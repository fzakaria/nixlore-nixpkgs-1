From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygame: mark as broken on darwin
Date: Sun, 20 Apr 2025 19:35:57 +0000
Message-ID: <399467.c2817309137@nixpkgs.nixlore.dev>
In-Reply-To: <399467@nixpkgs.nixlore.dev>
References: <399467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399467#issuecomment-2817309137
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the `pygame-ce` package needs this as well.

I'm currently bisecting `pygame` to try and figure out what's going on with this.
