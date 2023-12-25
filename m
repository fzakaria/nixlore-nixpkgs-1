From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certificate-ripper: init at 2.2.0
Date: Mon, 25 Dec 2023 18:12:21 +0000
Message-ID: <276299.c1869074124@nixpkgs.nixlore.dev>
In-Reply-To: <276299@nixpkgs.nixlore.dev>
References: <276299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276299#issuecomment-1869074124
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I added a patch for the temporary directory. It turns out you can't just override the `HOME` environment variable to trick `System.getProperty("user.home")`
