From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue: VentoyGUI missing & no app shortcut created..
Date: Fri, 19 Jan 2024 13:58:08 +0000
Message-ID: <282036.c1900471854@nixpkgs.nixlore.dev>
In-Reply-To: <282036@nixpkgs.nixlore.dev>
References: <282036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282036#issuecomment-1900471854
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding `withGtk3 = true;` an application shortcut was created, but if I click on it nothing happens.
Also if I try to launch from the console, nothing happens. No error messages.
Adding `sudo` does not fix the problem..

![Bildschirmfoto vom 2024-01-19 14-52-19](https://github.com/NixOS/nixpkgs/assets/4227548/932f8e1a-4955-45fb-87e6-7a302d7f7e3e)

![Bildschirmfoto vom 2024-01-19 14-53-49](https://github.com/NixOS/nixpkgs/assets/4227548/3165ac4f-25f8-45df-a3a9-b8f32b505881)
