From: "char" <char@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: init at 1.17.1
Date: Thu, 10 Oct 2024 08:36:21 +0000
Message-ID: <346698.c2404458263@nixpkgs.nixlore.dev>
In-Reply-To: <346698@nixpkgs.nixlore.dev>
References: <346698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346698#issuecomment-2404458263
X-GitHub-Login: char
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone wants to run this as-is on wayland, it looks like deskflow wants libportal >= 0.8 and libei >= 1.3 so you'll need to provide those instead of the current versions, but libei is up to date on unstable and there's an input-leap related PR that will update libportal
