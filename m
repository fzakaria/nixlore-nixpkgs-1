From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr-1.7.20 failed with exit code 2 after 11s in buildPhase
Date: Sun, 29 Dec 2024 12:34:09 +0000
Message-ID: <368161.c2564710912@nixpkgs.nixlore.dev>
In-Reply-To: <368161@nixpkgs.nixlore.dev>
References: <368161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368161#issuecomment-2564710912
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you send the patch as a file, because rn there are a bunch of errors with it
```
epson.patch:14: trailing whitespace.
 
epson.patch:26: space before tab in indent.
 			*pCurSize = (nNewSize);									\
epson.patch:27: space before tab in indent.
 		}
epson.patch:28: trailing whitespace.
 		
epson.patch:42: trailing whitespace.
 
error: corrupt patch at line 69
```
