From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixops-dns: 1.0 -> 1.0.1
Date: Fri, 15 Mar 2024 11:29:12 +0000
Message-ID: <296062.rc1526145908@nixpkgs.nixlore.dev>
In-Reply-To: <296062.rc1525732800@nixpkgs.nixlore.dev>
References: <296062@nixpkgs.nixlore.dev> <296062.rc1525732800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296062#discussion_r1526145908
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixops-dns/go.mod b/pkgs/by-name/ni/nixops-dns/go.mod
> @@ -0,0 +1,15 @@
> +module github.com/kamilchm/nixops-dns

Yes, I just clicked archive on the nixops-dns repo because I haven't used it in years. The best thing to do would be to fork it and add these files there. It's a pretty simple tool, and it's less than 100 lines of Go. It should be easy to modify and maintain for anyone who needs it. Thx @aaronjheng  for taking care of it in the nixpkgs.
