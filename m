From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add `nostrictaliasing` hardening flag support
Date: Sun, 06 Apr 2025 18:21:26 +0000
Message-ID: <396541.c2781544026@nixpkgs.nixlore.dev>
In-Reply-To: <396541@nixpkgs.nixlore.dev>
References: <396541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396541#issuecomment-2781544026
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surely if a project depends on incorrect aliasing assumptions it can disable strict aliasing on its own. I don’t find the reason given very compelling.
