From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: add webrtc support on wayland
Date: Sat, 22 Jun 2024 10:22:02 +0000
Message-ID: <321710.c2183971674@nixpkgs.nixlore.dev>
In-Reply-To: <321710@nixpkgs.nixlore.dev>
References: <321710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321710#issuecomment-2183971674
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is on by default as most of my programs still use the v4l2l backend. I'd love that feature to be easily addable by the override you mentioned, but with something like vesktop I believe the defaults should work for the most naive user. I will test if this work without having to enable anything and let you know.
