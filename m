From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Tue, 21 Jan 2025 13:27:27 +0000
Message-ID: <368739.c2604736616@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2604736616
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see,
so basically inodes have certain storage allocated before itself (which is pre-allocated inodes), however what i don't understand is, it shouldn't matter since btrfs can occupy in the remaining storage right? which in my case i had 2Gb?
