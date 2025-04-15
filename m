From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Tue, 15 Apr 2025 15:36:01 +0000
Message-ID: <398002.c2806331144@nixpkgs.nixlore.dev>
In-Reply-To: <398002@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002#issuecomment-2806331144
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because I had noticed CI builds failing on darwin, I tried adding a `substituteInPlace` fix to replace the now-deprecated `Q_OS_MAC` macro with `Q_OS_DARWIN`.
