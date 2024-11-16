From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not sign with package `qdigidoc` and eID card
Date: Sat, 16 Nov 2024 18:42:40 +0000
Message-ID: <334397.c2480732248@nixpkgs.nixlore.dev>
In-Reply-To: <334397@nixpkgs.nixlore.dev>
References: <334397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334397#issuecomment-2480732248
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw, the certificate got updated recently, again.

I ran this command to obtain the latest certificate:
```
$ openssl s_client -showcerts -connect eid-dd.ria.ee:443 </dev/null 2>/dev/null|openssl x509 -outform PEM > eid-ts.pem
```
![image](https://github.com/user-attachments/assets/ddab2379-2e44-4138-98cb-e0d4e8543b9c)

![image](https://github.com/user-attachments/assets/91fce6a3-4b2c-4346-b6de-b241a8a5c9e8)
