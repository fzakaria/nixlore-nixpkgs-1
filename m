From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine module does not autostart
Date: Thu, 05 Sep 2024 19:42:50 +0000
Message-ID: <339865.c2332504615@nixpkgs.nixlore.dev>
In-Reply-To: <339865@nixpkgs.nixlore.dev>
References: <339865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339865#issuecomment-2332504615
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does your `graphical-session.target` get started? If you are not using a traditional DE, you might need to use a wrapper to start the target for you
