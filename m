From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tealdeer: rustls -> native-tls
Date: Sat, 05 Oct 2024 00:44:36 +0000
Message-ID: <346497.c2394824601@nixpkgs.nixlore.dev>
In-Reply-To: <346497@nixpkgs.nixlore.dev>
References: <346497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346497#issuecomment-2394824601
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like Rustls is the upstream default and what they build their own releases with. I think sticking with the memory‐safe implementation makes more sense without a strong reason to diverge from that.
