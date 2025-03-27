From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 'about:buildconfig' page does not exist
Date: Thu, 27 Mar 2025 16:00:47 +0000
Message-ID: <393758.c2758577964@nixpkgs.nixlore.dev>
In-Reply-To: <393758@nixpkgs.nixlore.dev>
References: <393758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393758#issuecomment-2758577964
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a good chance this is intentional, to avoid the final package depending on development libraries.
