From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] mesa: default to Apple libGL on Darwin
Date: Thu, 20 Jun 2024 10:01:59 +0000
Message-ID: <290421.c2180293913@nixpkgs.nixlore.dev>
In-Reply-To: <290421@nixpkgs.nixlore.dev>
References: <290421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290421#issuecomment-2180293913
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libGL, libGLU and libGLX are different libraries, so you use the ones you need. Generally you shouldn't explicitly use libglvnd or mesa unless you know exactly what you're doing.
