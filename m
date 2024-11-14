From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Thu, 14 Nov 2024 03:30:31 +0000
Message-ID: <350777.c2475340275@nixpkgs.nixlore.dev>
In-Reply-To: <350777@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#issuecomment-2475340275
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will conflict with both #355758 and #355768 when they merge, I believe.  So I think it makes sense to let those merge first and then deal with the conflicts here, esp. since it sounds like there are still unresolved issues with webkitgtk here anyway, correct?
