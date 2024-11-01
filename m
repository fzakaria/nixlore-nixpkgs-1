From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: allow custom java -Xmx value
Date: Fri, 01 Nov 2024 20:02:33 +0000
Message-ID: <352597.r2410803977@nixpkgs.nixlore.dev>
In-Reply-To: <352597@nixpkgs.nixlore.dev>
References: <352597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352597#pullrequestreview-2410803977
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested it on x86_64-linux by checking the dbeaver.ini file, and by setting xmx to a lower than 64m value in which case it crashes as it is less xms, as expected. LGTM!

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
