From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ed-odyssey-materials-helper: init at 2.156
Date: Tue, 25 Mar 2025 16:32:32 +0000
Message-ID: <389035.r2714435812@nixpkgs.nixlore.dev>
In-Reply-To: <389035@nixpkgs.nixlore.dev>
References: <389035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389035#pullrequestreview-2714435812
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just noticed something actually. This needs `desktop-file-utils` at runtime to register itself as a url handler for edomh:// type links. Without it fails to register itself properly. 

I tested it with `desktop-file-utils` and that works nicely. So please add `desktop-file-utils` as a runtime dependency.
