From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Monero
Date: Thu, 15 Aug 2024 00:28:05 +0000
Message-ID: <334345.c2290149281@nixpkgs.nixlore.dev>
In-Reply-To: <334345@nixpkgs.nixlore.dev>
References: <334345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334345#issuecomment-2290149281
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did you try this?
```
extraConfig = ''
  confirm-external-bind=1
'';
```
