From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmodelica: qtWebKit is currently marked as insecure
Date: Sun, 19 Nov 2023 09:41:38 +0000
Message-ID: <268371.c1817802328@nixpkgs.nixlore.dev>
In-Reply-To: <268371@nixpkgs.nixlore.dev>
References: <268371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268371#issuecomment-1817802328
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean the OpenModelica github page or `omedit` package here on NixOS?

- qtwebkit-5 is insecure and not supported by qt 
- OpenModelica.medit ( version packaged in nixpkgs )  is using qtwebkit-5

there is not much nixpkgs can do, unless OpenModelica implements support for newer qtwebkit ( I am not even sure If it's a thing ) 

hopefully this makes sense, please feel free to follow up with questions, sometimes it's hard to provide all information in concise and well understood manner
