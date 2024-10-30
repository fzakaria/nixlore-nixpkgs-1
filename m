From: "sbancuz" <sbancuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wgpu-native: init at 22.1.0.5
Date: Wed, 30 Oct 2024 08:12:41 +0000
Message-ID: <348084.c2446127017@nixpkgs.nixlore.dev>
In-Reply-To: <348084@nixpkgs.nixlore.dev>
References: <348084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348084#issuecomment-2446127017
X-GitHub-Login: sbancuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now very few packages use these bindings, but I could try to package the bindings for python (https://github.com/pygfx/wgpu-py) to test this package. It's not much, but it's better than a demo app. I've not found a lot of stuff that depends on it. Would that be enough? If so, do I make another pr that depends on this?
