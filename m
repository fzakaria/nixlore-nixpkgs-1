From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iscc: init at 6.2.2
Date: Thu, 03 Jul 2025 13:53:56 +0000
Message-ID: <300740.c3032370956@nixpkgs.nixlore.dev>
In-Reply-To: <300740@nixpkgs.nixlore.dev>
References: <300740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300740#issuecomment-3032370956
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seanybaggins, have you tried running the resulting InnoSetup executable on Windows? In my case it works under wine, but refuses to start on Windows:
![image](https://github.com/user-attachments/assets/6d9a8812-7b31-4bd3-9fa6-d3077c88e70b)
I suspect it's a consequence of running ISCC under wine...
