From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Wed, 22 Jan 2025 20:45:23 +0000
Message-ID: <373461.c2608227658@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#issuecomment-2608227658
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are shipping the rerun cli with all the features in official distribution channel so I was surprised not to have the web viewer support included. Having a separate package would be add since this is the same binary name.
Are there nixpkgs packages following this pattern? I've seen for ffmpeg the ffmpeg-full variant but otherwise I can't think of anything else
