From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ophcrack-gui: init at 3.8.0
Date: Thu, 13 Jun 2024 10:19:19 +0000
Message-ID: <290496.c2165235186@nixpkgs.nixlore.dev>
In-Reply-To: <290496@nixpkgs.nixlore.dev>
References: <290496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290496#issuecomment-2165235186
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should this be merged with "ophcrack-cli" ? I mean you can still have two top level attributes, but merge common bits ?
> 
> or you can have one derivation and make GUI as parameter ?

Im not quite sure, the gui produces same result when argument/options are passed same as ophcrack-cli but when the program ophcrack is executed, the GUI can only be used. i only adopted same spec like [Kali](https://www.kali.org/tools/ophcrack/) for building the package. Here in Kali they have ophcrack-cli and ophcrack.
