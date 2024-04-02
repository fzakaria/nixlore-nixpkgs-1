From: "ok-nick" <ok-nick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2patool: init at 0.8.2
Date: Tue, 02 Apr 2024 04:53:43 +0000
Message-ID: <292020.c2031081458@nixpkgs.nixlore.dev>
In-Reply-To: <292020@nixpkgs.nixlore.dev>
References: <292020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292020#issuecomment-2031081458
X-GitHub-Login: ok-nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests try to send network requests to http://timestamp.digicert.com, which isn't allowed in a sandboxed build. I've disabled them for now.
