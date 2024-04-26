From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sunshine: add autoStart attr
Date: Fri, 26 Apr 2024 11:45:48 +0000
Message-ID: <306761.c2079227843@nixpkgs.nixlore.dev>
In-Reply-To: <306761@nixpkgs.nixlore.dev>
References: <306761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306761#issuecomment-2079227843
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could but you'd have to dig into the implementation detail of the service for that. For this kind of service, being able to configure whether it should start automatically or not seems like a common enough need to add a high-level option.
