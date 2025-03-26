From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Wed, 26 Mar 2025 09:18:01 +0000
Message-ID: <355189.c2753703214@nixpkgs.nixlore.dev>
In-Reply-To: <355189@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#issuecomment-2753703214
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Discussion: Can this be expressed as another strategy in the pipeline API?

Maybe? The pipeline API is still marked as experimental and not really documented. I don't feel like trying to fit this into an undocumented API. It could be a followup PR by someone else. Maybe @adrian-gierakowski is interested. The algorithm is designed to work on its own though, so I don't think it's needed for merging this.
