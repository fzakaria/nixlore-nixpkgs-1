From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hibernation not being automatic using a swap file
Date: Fri, 26 Jan 2024 12:02:02 +0000
Message-ID: <276374.c1911964123@nixpkgs.nixlore.dev>
In-Reply-To: <276374@nixpkgs.nixlore.dev>
References: <276374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276374#issuecomment-1911964123
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if its really suppposed to be an automatic process but as far as I am concerned even with upgrading to systemd 255 from nixpkgs-master still same issues
![image](https://github.com/NixOS/nixpkgs/assets/77834479/5a91b340-42d0-4078-b282-e5579cf4552d)

basically is this supposed to be an automatic process like regesting where the file is and continuing from there
for context
it now doesn't crash when I systemctl hibernate
but when I open my system nothing is restored so its as if I did no hibernation
@charmoniumQ @YHNdnzj
