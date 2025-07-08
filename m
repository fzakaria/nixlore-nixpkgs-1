From: "martinfarnan" <martinfarnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picoscope: fails to open Fatal Unhandled Exception
Date: Tue, 08 Jul 2025 19:27:55 +0000
Message-ID: <423343.c3050073602@nixpkgs.nixlore.dev>
In-Reply-To: <423343@nixpkgs.nixlore.dev>
References: <423343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423343#issuecomment-3050073602
X-GitHub-Login: martinfarnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found some additional debug files... they seem to confirm that the device specific libraries are not installed. (It is looking for the right library for my particular Oscilloscope but not finding it)

[trace.xml.txt](https://github.com/user-attachments/files/21130160/trace.xml.txt)
