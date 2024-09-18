From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Davinci Resolve missing Wayland plugins
Date: Wed, 18 Sep 2024 23:29:24 +0000
Message-ID: <341634.c2359622246@nixpkgs.nixlore.dev>
In-Reply-To: <341634@nixpkgs.nixlore.dev>
References: <341634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341634#issuecomment-2359622246
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I don’t think that’s enough, unfortunately. I have a vague memory of messing around with this many months ago and it had something to do with a version mismatch between the Nixpkgs-provided qtwayland and the upstream provided Qt libs. Fixing would likely involve replacing the bundled Qt libs with our own. (This is all a vague memory, though, and I might be wrong).
