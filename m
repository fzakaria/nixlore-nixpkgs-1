From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stockfish: support aarch64-darwin
Date: Fri, 23 Feb 2024 18:49:06 +0000
Message-ID: <290749.c1961826509@nixpkgs.nixlore.dev>
In-Reply-To: <290749@nixpkgs.nixlore.dev>
References: <290749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290749#issuecomment-1961826509
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool!

```
❯ ./result/bin/stockfish
Stockfish 16 by the Stockfish developers (see AUTHORS file)
d

 +---+---+---+---+---+---+---+---+
 | r | n | b | q | k | b | n | r | 8
 +---+---+---+---+---+---+---+---+
 | p | p | p | p | p | p | p | p | 7
 +---+---+---+---+---+---+---+---+
 |   |   |   |   |   |   |   |   | 6
 +---+---+---+---+---+---+---+---+
 |   |   |   |   |   |   |   |   | 5
 +---+---+---+---+---+---+---+---+
 |   |   |   |   |   |   |   |   | 4
 +---+---+---+---+---+---+---+---+
 |   |   |   |   |   |   |   |   | 3
 +---+---+---+---+---+---+---+---+
 | P | P | P | P | P | P | P | P | 2
 +---+---+---+---+---+---+---+---+
 | R | N | B | Q | K | B | N | R | 1
 +---+---+---+---+---+---+---+---+
   a   b   c   d   e   f   g   h

Fen: rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1
Key: 8F8F01D4562F59FB
Checkers: 
go
info string NNUE evaluation using nn-5af11540bbfe.nnue enabled
info depth 1 seldepth 1 multipv 1 score cp 2 nodes 20 nps 6666 hashfull 0 tbhits 0 time 3 pv g1f3
info depth 2 seldepth 2 multipv 1 score cp 2 nodes 40 nps 13333 hashfull 0 tbhits 0 time 3 pv g1f3
info depth 3 seldepth 2 multipv 1 score cp 16 nodes 70 nps 23333 hashfull 0 tbhits 0 time 3 pv c2c3
info depth 4 seldepth 2 multipv 1 score cp 29 nodes 101 nps 33666 hashfull 0 tbhits 0 time 3 pv e2e4
```
