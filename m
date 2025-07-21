From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: mic and cam not working on element call
Date: Mon, 21 Jul 2025 21:37:06 +0000
Message-ID: <378794.c3099226692@nixpkgs.nixlore.dev>
In-Reply-To: <378794@nixpkgs.nixlore.dev>
References: <378794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378794#issuecomment-3099226692
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An other way to test the bug : 

- activate experimental feature in Element
- Go to experimental settings
- activate "Element call video room"
- create a new video room
- go to the new video room
- check that camera and mic are set
- camera seems working
- click on "join the call"
- camera isn't working anymore and you appear as mute
- if you play with switching off and on your mic or cam, you might end with an error screen saying : 
```
Something went wrong
could not establish pc connection
```
