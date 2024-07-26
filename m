From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire has a huge build-time closure
Date: Fri, 26 Jul 2024 20:31:10 +0000
Message-ID: <330250.c2253465858@nixpkgs.nixlore.dev>
In-Reply-To: <330250@nixpkgs.nixlore.dev>
References: <330250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330250#issuecomment-2253465858
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffado was made headless recently, but Qt is still pulled in via qv4l2 in v4l-tools. I'm not entirely sure what we can really do to reduce this without losing features, but suggestions are welcome.
