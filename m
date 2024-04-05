From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenetwork-filesharing does not work in dolphin
Date: Fri, 05 Apr 2024 06:23:57 +0000
Message-ID: <290515.c2039036107@nixpkgs.nixlore.dev>
In-Reply-To: <290515@nixpkgs.nixlore.dev>
References: <290515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290515#issuecomment-2039036107
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work, but differently. Prompts for a password change, and if you enter it, nothing happens.
![image](https://github.com/NixOS/nixpkgs/assets/6453661/79efa977-28b6-4de7-8753-8c637d87aa97)

Also, Windows Shares tab whines on kio qt being wrong version
![image](https://github.com/NixOS/nixpkgs/assets/6453661/df2cfa6c-7f00-4eed-905b-b91fdede1c12)
```
Could not load plugin from /nix/store/phqwx5gxccib9kzsprklrj8m8h68nwk4-kio-5.115.0/lib/qt-5.15.12/plugins/plasma/kcms/systemsettings/kcm_smb.so: The plugin '/nix/store/phqwx5gxccib9kzsprklrj8m8h68nwk4-kio-5.115.0/lib/qt-5.15.12/plugins/plasma/kcms/systemsettings/kcm_smb.so' uses incompatible Qt library. (5.15.0) [release]
```
