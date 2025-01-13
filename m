From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test
Date: Mon, 13 Jan 2025 21:06:34 +0000
Message-ID: <371915.c2588199899@nixpkgs.nixlore.dev>
In-Reply-To: <371915@nixpkgs.nixlore.dev>
References: <371915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371915#issuecomment-2588199899
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glog` builds, but the lomiri-download-manager does not. I'll drop the pkg-config changes then.
