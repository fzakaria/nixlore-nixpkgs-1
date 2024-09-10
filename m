From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: disable webrtc-audio-processing if unavailable
Date: Tue, 10 Sep 2024 09:56:11 +0000
Message-ID: <339012.c2340207064@nixpkgs.nixlore.dev>
In-Reply-To: <339012@nixpkgs.nixlore.dev>
References: <339012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339012#issuecomment-2340207064
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand why one would be more readable than the other? The only difference is whether you your absent value is null or an empty list, and given that we'll only ever used at most one, I don't understand what the point would be of keeping a list around?
