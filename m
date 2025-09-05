From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 05 Sep 2025 17:03:15 +0000
Message-ID: <414394.c3259149588@nixpkgs.nixlore.dev>
In-Reply-To: <414394@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#issuecomment-3259149588
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/05047c95-4342-4cd9-aea7-01f2ec8baa68

Also, we need to do something about our UI, `refind-install` script (built in), actually gets a default UI and good looking UI like below:

https://github.com/user-attachments/assets/82965ab2-9150-4e36-90d6-4dbd2bb26d16

The issue is that we are not even installing the required fonts and images (refind-install does that).
