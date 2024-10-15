From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pixelflasher: init at 7.11.1.0
Date: Tue, 15 Oct 2024 23:24:13 +0000
Message-ID: <336191.c2415333821@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191#issuecomment-2415333821
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romner-set thanks for the feedback! I've updated the application and added the workaround `PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python` to the application wrapper. It now launches for me without error.
