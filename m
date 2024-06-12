From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pantum-driver
Date: Wed, 12 Jun 2024 16:59:41 +0000
Message-ID: <319347.c2163512688@nixpkgs.nixlore.dev>
In-Reply-To: <319347@nixpkgs.nixlore.dev>
References: <319347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319347#issuecomment-2163512688
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it requires some additional headers now? This works:
```console
curl --header 'Host: drivers.pantum.com' --user-agent 'Mozilla/5.0 (X11; Linux x86_64; rv:109.0) Gecko/20100101 Firefox/115.0' --header 'Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/jxl,image/webp,*/*;q=0.8' --header 'Accept-Language: en-US,en;q=0.5' --cookie 'acw_tc=2ff62ca717182104526763710e9745960006f06f00e841ab72a6c5fc90; cdn_sec_tc=2ff62ca717182104526763710e9745960006f06f00e841ab72a6c5fc90; acw_sc__v2=6669cf9434f25a73c7dcefd2c5cf5d3623f968ab' --header 'Upgrade-Insecure-Requests: 1' --header 'Sec-Fetch-Dest: document' --header 'Sec-Fetch-Mode: navigate' --header 'Sec-Fetch-Site: cross-site' 'https://drivers.pantum.com/userfiles/files/download/drive/Pantum%20Ubuntu%20Driver%20V1_1_106.zip' --output 'Pantum Ubuntu Driver V1_1_106.zip'
```
