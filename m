From: "gchalakovmmi" <gchalakovmmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Onlyoffice document server fail to start
Date: Mon, 12 Jan 2026 21:15:09 +0000
Message-ID: <352443.c3740517144@nixpkgs.nixlore.dev>
In-Reply-To: <352443@nixpkgs.nixlore.dev>
References: <352443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352443#issuecomment-3740517144
X-GitHub-Login: gchalakovmmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it can help someone, I switched to a docker installation with this :
> 
> virtualisation.oci-containers.containers.onlyoffice =  {
>       image = "onlyoffice/documentserver:latest";
>       ports = ["8000:80"];
>       environmentFiles = [
>         config.age.secrets.onlyofficeDocumentServerKey.path
>       ];
>     };

Many thanks, this solved my issue!
