From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discover does not work right
Date: Fri, 22 Mar 2024 16:06:01 +0000
Message-ID: <298092.c2015419288@nixpkgs.nixlore.dev>
In-Reply-To: <298092@nixpkgs.nixlore.dev>
References: <298092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298092#issuecomment-2015419288
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not enable `services.packagekit.enable`. It does not work, and Discover will work without it.
