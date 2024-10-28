From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby vulnerability roundup 002
Date: Mon, 28 Oct 2024 08:00:06 +0000
Message-ID: <351833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351833
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the script in https://github.com/NixOS/nixpkgs/issues/58823#issue-428345860, the following packages have vulnerable dependencies: ([full log](https://gist.githubusercontent.com/FliegendeWurst/2ee54c035fa6355c1e668dd99ac51570/raw/8c10177fe0bbd63cd9b712caafb0cb5b75f16626/bundler-audit-log.txt))

- [ ] mailcatcher (@zarelit @nicknovitski)
- [ ] redis-dump (@offlinehacker @manveru @nicknovitski)
- [ ] scss-lint (@lovek323 @nicknovitski)
- [ ] corundum (@nyarly @nicknovitski)
- [ ] github-changelog-generator (@Scriptkiddi @nicknovitski)
- [ ] xcode-install (@q3k)
- [ ] travis (@zimbatm @nicknovitski)
- [ ] watson-ruby (@robertodr @nicknovitski)
- [ ] mdl (@Gerschtli @manveru @nicknovitski @totoroot)
- [ ] jsduck (@periklis @nicknovitski)
- [ ] license_finder (no maintainers)
- [ ] jazzy (@peterromfeldhk @nicknovitski)
- [x] sqlint (@ariutta @nicknovitski @purcell) #351942
- [x] gemstash (@viraptor)
- [ ] cocoapods (@peterromfeldhk)
- [ ] fusuma (@nicknovitski @Br1ght0ne)
- [x] redmine (@aanderse @felixsinger @megheaiulian) #352106
- [x] maid (@alanpearce) #352628
- [ ] ronn (@zimbatm @nicknovitski)
- [x] bashly (@drupol) #355134
- [ ] flatito (@Rucadi)
- [x] pghero (@tie) #353756
- [ ] coltrane (@PanAeon)
- [ ] doing (@ktf @nicknovitski)
- [ ] taskjuggler (@manveru @nicknovitski)
- [ ] pt (@sarcasticadmin)
- [ ] jekyll (no maintainers)
- [x] gollum (@erictapen @jgillich @nicknovitski @bbenno)
- [ ] terraforming (@kalbasit)
- [ ] terraform-landscape (@mbode @manveru @nicknovitski)
- [ ] terraspace (@mislavzanic)
- [ ] bitbucket-server-cli (@jgertm @nicknovitski)
- [ ] gitlab (@NixOS/gitlab)
- [ ] danger-gitlab (@balsoft)
- [ ] git-fame (@expipiplus1 @nicknovitski)
- [ ] ledger-web (@peterhoeg @manveru @nicknovitski)
- [x] sensu (@ctheune @peterhoeg @manveru @nicknovitski) #351916
- [ ] riemann-dash (@manveru @nicknovitski)
- [ ] discourse (@talyz)
- [ ] showoff (@mwilsoncoding @nicknovitski)
- [ ] elm-github-install (@roberth @nicknovitski)
- [ ] fpm (@manveru @nicknovitski)
- [ ] licensee (@sternenseemann)
- [ ] mpdcron (@lovek323 @manveru)
- [ ] metasploit (@fabaff @makefu)
- [ ] cewl (no maintainers)
- [ ] ronin (@Ch1keen)
- [ ] procodile (@manveru @nicknovitski)
- [ ] anystyle-cli (@shamilt @SCOTT-HAMILTON)
- [ ] html-proofer (no maintainers)
- [ ] chef-cli (@dylanmtaylor)
- [ ] inspec (@dylanmtaylor)
- [ ] fluentd (@offlinehacker @nicknovitski)
- [ ] t (@offlinehacker @manveru @nicknovitski)
- [ ] polar (@jluttine)
- [ ] td (@groodt @nicknovitski)
- [ ] riemann-tools (@manveru @nicknovitski)
- [ ] hue-cli (@manveru @nicknovitski)
- [x] asciidoctor-with-extensions (@doronbehar)
- [ ] kramdown-asciidoc (no maintainers)
- [x] asciidoctor (@yacinehmito @nicknovitski)
- [ ] fastlane (@peterromfeldhk @nicknovitski @shahrukh330)
- [ ] oxidized (@nicknovitski @n0emis @vidister @johannwagner @yu-re-ka)

To check whether your update is sufficient, run `bundler-audit check` in the directory with the lockfile.

Note: do not reply to this issue directly (will send an email to all pinged maintainers). Open a PR and reference this issue.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351833
