From: "ethernet-gravy" <ethernet-gravy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```onedrive v2.5.3``` service does not exist
Date: Wed, 11 Dec 2024 16:50:48 +0000
Message-ID: <363336.c2536536595@nixpkgs.nixlore.dev>
In-Reply-To: <363336@nixpkgs.nixlore.dev>
References: <363336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363336#issuecomment-2536536595
X-GitHub-Login: ethernet-gravy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the output of the ```cat``` commands:
![image](https://github.com/user-attachments/assets/bc4b50bb-79b5-4b6c-960c-ff937db21fcc)
They seem to be identical.

I have had it working before. Usually when it breaks it's the weird hash collision thing with the same versioned package that I was seeing before switching to ```nixpkgs-unstable```. I can fix that by disabling the option and clearing the cache. Honestly the only thing I can think of doing now is jut defining a custom service that runs onedrive.
