From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Thu, 01 Aug 2024 16:10:27 +0000
Message-ID: <328890.c2263443960@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2263443960
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about this a fair amount but haven't come up with any better solutions. And to be frank, you seem much more knowledgeable than me about much of the details -- part of my hesitation is my poor familiarity with C and the C wrapper (simple as it may be).

Part of my wonders -- wouldn't it make sense for the wrapped package to be the default espanso on Linux? It seems like the `setcap` process is part of the recommended installation. I also use darwin quite a bit, and espanso works great with just a `cargo build`.

If espanso *without* the wrapper doesn't work, wouldn't it be best to make the wrapped espanso the only option?
