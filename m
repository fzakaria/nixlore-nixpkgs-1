From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lokinet useLocally messes up DNS
Date: Mon, 22 Jan 2024 21:01:39 +0000
Message-ID: <275512.c1904810166@nixpkgs.nixlore.dev>
In-Reply-To: <275512@nixpkgs.nixlore.dev>
References: <275512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275512#issuecomment-1904810166
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the reply @wyndon 

Another issue with Lokinet completely replacing nameservers is that if Lokinet crashes or needs to be shutdown, then DNS lookups are broken.

Personally, I would like to have the Lokinet entry as last in the resolv.conf list, after `networking.nameservers`.

Though someone else may want Lokinet before. So perhaps some option of entry location could be used..

Regardless of options, would be much appreciated to have some or any solution, because as of now `networking.nameservers` is completely discarded without notice.
