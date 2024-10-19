From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: 2022.3.0 -> 2023.3.0
Date: Sat, 19 Oct 2024 20:27:26 +0000
Message-ID: <267171.c2424196471@nixpkgs.nixlore.dev>
In-Reply-To: <267171@nixpkgs.nixlore.dev>
References: <267171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267171#issuecomment-2424196471
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> source> building '/nix/store/0ram1h913ij12wbb5nzp3ai0bf6vp5n5-source.drv'
> source> 
> source> trying https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sample_templates/XPSDK401.zip
> source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> source>                                  Dload  Upload   Total   Spent    Left  Speed
> source>   0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> source> curl: (56) The requested URL returned error: 404
> source> error: cannot download source from any mirror
> ```

The url is changed for that zip file.
[0001-fixed-xplane-xpsdk401-url.patch.txt](https://github.com/user-attachments/files/17447269/0001-fixed-xplane-xpsdk401-url.patch.txt)

Does the wine support work? 
On the older versions [that I saw on youtube], there used to be a freetrack mode. 
On the newer versions the same menu is under x-plane that has the wine related options. But I can't really get it to work. Or test that's it's working.
