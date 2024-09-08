From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BoxBuddy BUG: Unable to launch apps from UI and also from the menu
Date: Sun, 08 Sep 2024 18:30:16 +0000
Message-ID: <340460.c2336780738@nixpkgs.nixlore.dev>
In-Reply-To: <340460@nixpkgs.nixlore.dev>
References: <340460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340460#issuecomment-2336780738
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some more infos on this:

I am getting the following errors for each of the installed applications when trying to start them from the BoxBuddy applications list, I got those errors after starting BoxBuddy from the terminal and watching all output =>

Error for "4K Video Downloader+":
```
[2024-09-08 18:11:25.751419] [0x00007ff3f0ff96c0] [info]    started
QEventLoop: Cannot be used without QApplication
[2024-09-08 18:11:25.751451] [0x00007ff3ef7f66c0] [info]    started
[2024-09-08 18:11:25.751472] [0x00007ff3f07f86c0] [info]    started
[2024-09-08 18:11:25.751489] [0x00007ff3efff76c0] [info]    started
[2024-09-08 18:11:25.751506] [0x00007ff3eeff56c0] [info]    started
[2024-09-08 18:11:25.751535] [0x00007ff3ee7f46c0] [info]    started
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid
Aborted (core dumped)
```

Error for "Gdebi Package installer":
`Error: crun: executable file 'gdebi-gtk %f' not found in $PATH: No such file or directory: OCI runtime attempted to invoke a command that was not found`

Error for "TeXInfo":
`info: Terminal type 'dumb' is not smart enough to run Info`

Error for "Synaptic Package Manager":
```
The value for the SHELL variable was not found in the /etc/shells file

This incident has been reported.
```

Error for "Vim":
`Error: crun: executable file 'vim' not found in $PATH: No such file or directory: OCI runtime attempted to invoke a command that was not found`

Error for "Zutty":
```
Warning: could not set locale!
Expect broken international characters (or fix your locale)!
E [fontpack.cc:218] Error: No Regular variant of the requested font '9x18' could be identified.
terminate called after throwing an instance of 'std::runtime_error'
  what():  No suitable files for '9x18' found!
```
